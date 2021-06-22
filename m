From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus regex substitutions have to be escaped
Date: Tue, 22 Jun 2021 15:47:42 +0000
Message-ID: <126083.c866104919@nixpkgs.nixlore.dev>
In-Reply-To: <126083@nixpkgs.nixlore.dev>
References: <126083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126083#issuecomment-866104919
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, according to the envsubst man page, maybe SHELL_FORMAT can be used? https://www.gnu.org/software/gettext/manual/html_node/envsubst-Invocation.html 

It sounds like it limits the substitution to exactly the named variables.

(I don't think it's relevant for the fix, but note that we can't use the braced version either, since that's also permissible as prometheus match groups)

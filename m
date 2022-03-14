From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: respect global dbusSupport flag
Date: Mon, 14 Mar 2022 22:18:15 +0000
Message-ID: <164157.c1067357703@nixpkgs.nixlore.dev>
In-Reply-To: <164157@nixpkgs.nixlore.dev>
References: <164157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164157#issuecomment-1067357703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not really see the benefit. Each extra option makes the expression more cluttered and less maintainable, and `dbus` is a pretty tiny dependency anyway. There would need to be a stronger argument to justify the extra noise. The explanation of devdocs disabling is unsatisfactory too.

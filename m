From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 07 Sep 2021 16:37:44 +0000
Message-ID: <137003.rc703668294@nixpkgs.nixlore.dev>
In-Reply-To: <137003@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r703668294
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/sip-communicator.properties b/pkgs/servers/jigasi/sip-communicator.properties
> @@ -0,0 +1,252 @@
> +#Sample config with one XMPP and one SIP account configured

Does this file need to be committed in nixpkgs? It looks like it could just be copied from `$src` to `$out`.

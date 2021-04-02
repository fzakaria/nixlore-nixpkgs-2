From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md2gemini: init at 1.8.1
Date: Fri, 02 Apr 2021 12:40:32 +0000
Message-ID: <117917.rc606218721@nixpkgs.nixlore.dev>
In-Reply-To: <117917.rc603082925@nixpkgs.nixlore.dev>
References: <117917@nixpkgs.nixlore.dev> <117917.rc603082925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117917#discussion_r606218721
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/md2gemini/default.nix b/pkgs/development/python-modules/md2gemini/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0mfa0f0m762168fbsxjr1cx9yhj82dr8z1d28jl6hj9bkqnvvwiy";
> +  };
> +
> +  meta = with lib; {
> +    description = "Markdown to Gemini text format conversion library";
> +    homepage = "https://github.com/makeworld-the-better-one/md2gemini";
> +    license = licenses.lgpl3Plus;

Added.

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_n8n:_0.168.1_=E2=86=92_0.169.0?=
Date: Wed, 23 Mar 2022 06:46:01 +0000
Message-ID: <165066.rc832900859@nixpkgs.nixlore.dev>
In-Reply-To: <165066.rc832898135@nixpkgs.nixlore.dev>
References: <165066@nixpkgs.nixlore.dev> <165066.rc832898135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165066#discussion_r832900859
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/n8n/default.nix b/pkgs/applications/networking/n8n/default.nix
> @@ -17,6 +17,12 @@ nodePackages.n8n.override {
>    meta = with lib; {
>      description = "Free and open fair-code licensed node based Workflow Automation Tool";
>      maintainers = with maintainers; [ freezeboy k900 ];
> -    license = licenses.asl20;
> +    license = {
> +      fullName = "Sustainable Use License";
> +      url = "https://github.com/n8n-io/n8n/blob/fa7b12c3a3e81b86c76b6490b0d6e4f81115ded8/LICENSE.md";

Maybe link to the 0.169.0 tag then? It's a custom-written license, so I intentionally linked a commit in case they decide to alter the wording.

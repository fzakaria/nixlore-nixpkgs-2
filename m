From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Tue, 23 May 2023 09:30:23 +0000
Message-ID: <222939.rc1201907459@nixpkgs.nixlore.dev>
In-Reply-To: <222939.rc1148476947@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.rc1148476947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1201907459
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -332,6 +332,11 @@ in mkLicense lset) ({
>      fullName = "Common Public License 1.0";
>    };
>  
> +  csl = {
> +    fullName = "Cooperative Software License";

That sounds right to me as well.  It should be `free = false; redistributable = true;`.

From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aichat: init at 0.8.0
Date: Sun, 26 Mar 2023 14:25:58 +0000
Message-ID: <222232.rc1148567860@nixpkgs.nixlore.dev>
In-Reply-To: <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
References: <222232@nixpkgs.nixlore.dev> <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222232#discussion_r1148567860
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aichat/default.nix b/pkgs/tools/misc/aichat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256-7TTHBeZ68G6k5eHBL1zDGsYiTyx27fBbN7Rl9AiZTng=";
> +
> +  meta = with lib; {
> +    description = "Chat with gpt-3.5/chatgpt in terminal.";
> +    homepage = "https://github.com/sigoden/aichat";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.mwdomino ];

```suggestion
    maintainers = with maintainers; [ mwdomino ];
```

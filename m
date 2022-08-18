From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hebbot: init at 2.1
Date: Thu, 18 Aug 2022 20:11:49 +0000
Message-ID: <187178.rc949553884@nixpkgs.nixlore.dev>
In-Reply-To: <187178.patch.2bc0f53824e9@nixpkgs.nixlore.dev>
References: <187178@nixpkgs.nixlore.dev> <187178.patch.2bc0f53824e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187178#discussion_r949553884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-hebbot/default.nix b/pkgs/servers/matrix-hebbot/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    homepage = "https://github.com/haecker-felix/hebbot";
> +    changelog = "https://github.com/haecker-felix/hebbot/releases/tag/v${version}";
> +    license = with licenses; [ agpl3 ];
> +    maintainers = with maintainers; [ a-kenji ];
> +  };
> +
> +}
> +

```suggestion
  };
}
```
please remove the 2nd final new line

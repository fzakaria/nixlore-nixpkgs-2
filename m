From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Discourse: add plugins: assign, chat-integration, docs, prometheus, saved-searches
Date: Thu, 14 Oct 2021 17:20:06 +0000
Message-ID: <140904.rc729190767@nixpkgs.nixlore.dev>
In-Reply-To: <140904.patch.34ba7d2fdc6b@nixpkgs.nixlore.dev>
References: <140904@nixpkgs.nixlore.dev> <140904.patch.34ba7d2fdc6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140904#discussion_r729190767
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-voting/default.nix b/pkgs/servers/web-apps/discourse/plugins/discourse-voting/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    repo = "discourse-voting";
> +    rev = "fc4d23174eba1a57ddcba93eaf4a4e75d469d4a4";
> +    sha256 = "07mj667qn387kaafg475f36pgnannsrb2bdqi0zj487av43252qb";
> +  };
> +  meta = with lib; {
> +    homepage = "https://github.com/discourse/discourse-voting";
> +    maintainers = with maintainers; [ dpausp ];
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```

gpl2 is a deprecated license. We use Only or Plus suffixes.

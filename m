From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nostr-rs-relay: init at 0.8.9
Date: Sun, 07 May 2023 14:09:48 +0000
Message-ID: <227946.rc1186860399@nixpkgs.nixlore.dev>
In-Reply-To: <227946.patch.ab7fe9cbd5d8@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev> <227946.patch.ab7fe9cbd5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946#discussion_r1186860399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nostr-rs-relay/default.nix b/pkgs/servers/nostr-rs-relay/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Nostr relay written in Rust";
> +    homepage = "https://sr.ht/~gheartsfield/nostr-rs-relay/";
> +    changelog = "https://github.com/scsibug/nostr-rs-relay/releases/tag/${version}";
> +    maintainers = with maintainers; [ jurraca ];
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
that is the default for buildRustPackage

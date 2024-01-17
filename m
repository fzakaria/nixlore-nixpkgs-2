From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poco: add apache support flag
Date: Wed, 17 Jan 2024 12:16:31 +0000
Message-ID: <232337.r1827168972@nixpkgs.nixlore.dev>
In-Reply-To: <232337@nixpkgs.nixlore.dev>
References: <232337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232337#pullrequestreview-1827168972
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Building with `nix-shell -p 'poco.override { enableApacheSupport = true; }'` included in the logs:

```
-- Could NOT find APR (missing: APR_INCLUDE_DIR) 
-- Could NOT find APRUTIL (missing: APRUTIL_INCLUDE_DIR APRUTIL_LIBRARY) 
-- Could NOT find Apache2 (missing: APACHE2_INCLUDE_DIR) 
```

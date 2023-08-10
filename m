From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] streamdeck-ui: 2.0.6 -> 3.0.1
Date: Thu, 10 Aug 2023 12:35:58 +0000
Message-ID: <247618.c1673136496@nixpkgs.nixlore.dev>
In-Reply-To: <247618@nixpkgs.nixlore.dev>
References: <247618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618#issuecomment-1673136496
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for taking care of this - I attempted it myself but wasn't nearly that successful. I tried to check it out (as it appears to be broken-build at unstable anyway atm) but I fail with the following error I can't really explain as it is in propagatedBuildInputs and I tried adding it to nativeBuildInputs as well:
```
> ERROR: Could not find a version that satisfies the requirement pillow<10.0.0,>=9.4.0 (from streamdeck-linux-gui) (from versions: none)
> ERROR: No matching distribution found for pillow<10.0.0,>=9.4.0
```Maybe you can guide me some direction? :v:

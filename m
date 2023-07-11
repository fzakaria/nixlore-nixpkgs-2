From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kstars: ekos missing
Date: Tue, 11 Jul 2023 13:34:21 +0000
Message-ID: <242725.c1630846227@nixpkgs.nixlore.dev>
In-Reply-To: <242725@nixpkgs.nixlore.dev>
References: <242725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242725#issuecomment-1630846227
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `nix log nixpkgs/nixpkgs-unstable#kstars`:
```
-- Checking for module 'libindi'
--   Found libindi, version 1.9.8
-- INDI version 1.9.8 found in /nix/store/l06wlvsw2ivfcwj3qyf4pi6d3nk4z26g-indi-full-1.9.8/include/libindi, but at least version 2.0.0 is required
-- INDI version 1.9.8 found in /nix/store/l06wlvsw2ivfcwj3qyf4pi6d3nk4z26g-indi-full-1.9.8/include/libindi, but at least version 2.0.0 is required
# ...
-- The following OPTIONAL packages have not been found:

 * INDI (required version >= 2.0.0), Astronomical instrumentation control, <https://www.indilib.org>
   Support for controlling astronomical devices on Linux with KStars.
```So the INDI version is simply too old. :grimacing:

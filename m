From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2020.801.0 -> 2020.806.0
Date: Fri, 07 Aug 2020 07:06:33 +0000
Message-ID: <94833.rc466860741@nixpkgs.nixlore.dev>
In-Reply-To: <94833.patch.a3b810c58160@nixpkgs.nixlore.dev>
References: <94833@nixpkgs.nixlore.dev> <94833.patch.a3b810c58160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94833#discussion_r466860741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/bypass-tamper-detection.patch b/pkgs/games/osu-lazer/bypass-tamper-detection.patch
> @@ -0,0 +1,23 @@
> [...]
> +-            }
> +-            catch
> +-            {
> +-                // special case for android builds, which can't read DLLs from a packed apk.
> +-                // should eventually be handled in a better way.
> +-                VersionHash = $"{Version}-{RuntimeInfo.OS}".ComputeMD5Hash();
> +-            }
> ++            VersionHash = "253aa3a3a356a71295bf5b018cd4fda1";

does this need to be touched along with other updates?

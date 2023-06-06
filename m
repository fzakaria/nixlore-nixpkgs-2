From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: 0.17.2 -> 0.17.3
Date: Tue, 06 Jun 2023 15:05:16 +0000
Message-ID: <236266.c1578940992@nixpkgs.nixlore.dev>
In-Reply-To: <236266@nixpkgs.nixlore.dev>
References: <236266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236266#issuecomment-1578940992
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look good, thanks for doing this!

I'm noticing something different when I try running the upgrade script locally.
Running `$ nix-build -A lemmy-ui` fails for me with a warning that the nodejs version is insecure.
FYI @happysalada the oil script should probably fail rather than set the sha to "           }"

My upgrade results of pin.json are
```
{
  "version": "0.17.3",
  "serverSha256": "sha256-1ut0Crs5DAS/AjX7aZzFAIqmmeYlZu6xaRZZaUdT6Pk=",
  "serverCargoSha256": "sha256-gYWcaSIPR8FXk6blzEnuN27v5fushwk4LJEl6g3W+W8=",
  "uiSha256": "sha256-Y5CzPITLZ2+S2WOGNwDgDSqg9FzWgztnbUWYGk2PzoU=",
  "uiYarnDepsSha256": "            }"
}
```

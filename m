From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flutter stable (1.12.13+hotfix.9 -> 1.17.3), beta (1.15.17 -> 1.19.0-4.1.pre) and dev (1.17.0-dev.5.0 -> 1.20.0-0.0.pre) update
Date: Wed, 17 Jun 2020 17:47:35 +0000
Message-ID: <90681.r432634570@nixpkgs.nixlore.dev>
In-Reply-To: <90681@nixpkgs.nixlore.dev>
References: <90681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90681#pullrequestreview-432634570
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works great ! I've tested the 3 versions by running this script:

```sh
nix-review pr 90681

# Stable
flutter new stable
cd stable
flutter run
# check if it runs

cd ..

# Beta
flutter-beta new beta
cd beta
flutter-beta run
# check if it works

cd ..

# Dev
flutter-dev create dev
cd dev
flutter-dev run
# check if it works
```

I've got no issue with it and flutter web works.
It fixes #85574.

Reviewed-by: babariviere <babariviere@users.noreply.github.com>

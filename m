From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: Add WMA support
Date: Tue, 06 Dec 2022 23:04:52 +0000
Message-ID: <204878.c1340130194@nixpkgs.nixlore.dev>
In-Reply-To: <204878@nixpkgs.nixlore.dev>
References: <204878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204878#issuecomment-1340130194
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this change and I confirm that:
- `quodlibet` installed from `master` branch is unable to play WMA files, and shows the following dialog:

  ![image](https://user-images.githubusercontent.com/524268/206043479-b69f3552-6995-492c-a1e4-c8b890bd2ac7.png)
- `quodlibet` installed using `nix-build -A quodlibet https://github.com/LoveIsGrief/nixpkgs/archive/refs/heads/quodlibet-wma.zip` is capable of playing WMA files

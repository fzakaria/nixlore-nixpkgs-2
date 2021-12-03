From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Vala updates 2021-12-02
Date: Fri, 03 Dec 2021 09:00:36 +0000
Message-ID: <148372.c985331972@nixpkgs.nixlore.dev>
In-Reply-To: <148372@nixpkgs.nixlore.dev>
References: <148372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148372#issuecomment-985331972
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Edited on 3 Dec, 2021 23:00 UTC+8)

Vala versions we have after this PR:

- 0.40.25 (old LTS)
- 0.48.20 (latest LTS)
- 0.52.8 (old stable)
- 0.54.2 (latest stable)

Package that are still building with `vala_0_40`:

- `ping` - upstream has no more activity since Dec 2020, haven't found un-released fix yet
- `xfce.xfce4-namebar-plugin` - upstream has no more activity since May 2020, and no more commit since 1.0.0

`vala_0_48`, `vala_0_52` are not used by any packages currently.

Last cleanup PR is https://github.com/NixOS/nixpkgs/pull/127243, I didn't add alias for dropped versions following previous practice.

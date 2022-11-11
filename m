From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Fri, 11 Nov 2022 03:21:48 +0000
Message-ID: <189542.c1311182618@nixpkgs.nixlore.dev>
In-Reply-To: <189542@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#issuecomment-1311182618
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other missing images were in the first time startup popup, which I haven't been able to make reappear. Most of those were missing.

You can make those reappear by setting `/com/github/GradienceTeam/Gradience/first-run` to `true` in the dconf database (i.e., `dconf write /com/github/GradienceTeam/Gradience/first-run true`).

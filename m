From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sickgear:_0.24.15_=E2=86=92_0.25.11?=
Date: Fri, 15 Oct 2021 05:08:04 +0000
Message-ID: <141654.c944006876@nixpkgs.nixlore.dev>
In-Reply-To: <141654@nixpkgs.nixlore.dev>
References: <141654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141654#issuecomment-944006876
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sickbeard service, I created the pull request here: #141709 
I also updated headphones to follow the same format: #141708 

As for sickrage, just to make sure: they moved all the dependencies out of lib/ and into the requirements.txt. So I need to include all of those packages from nix in the build (I only ask because there are a lot of them :sweat_smile:

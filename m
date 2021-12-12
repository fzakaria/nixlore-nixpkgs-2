From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Audacity_3.0.2_:_can=E2=80=99t_close_after_saving_project_o?= =?utf-8?q?n_NixOS_21.05?=
Date: Sun, 12 Dec 2021 07:17:22 +0000
Message-ID: <130347.c991847021@nixpkgs.nixlore.dev>
In-Reply-To: <130347@nixpkgs.nixlore.dev>
References: <130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130347#issuecomment-991847021
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Versions after 3.0.2 implemented telemetry, which many people dislike for privacy reasons. They don’t include telemetry anymore, but that still prompted some users to fork Audacity to tenacity.
The decision to not update it until a solution is found was merged here: https://github.com/NixOS/nixpkgs/pull/129431
Some more discussion about it can be found in the NixOS discourse: https://discourse.nixos.org/t/should-we-support-free-audacity-forks/13960

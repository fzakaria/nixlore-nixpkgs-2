From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Audacity_3.0.2_:_can=E2=80=99t_close_after_saving_project_o?= =?utf-8?q?n_NixOS_21.05?=
Date: Fri, 10 Dec 2021 16:41:30 +0000
Message-ID: <130347.c991123919@nixpkgs.nixlore.dev>
In-Reply-To: <130347@nixpkgs.nixlore.dev>
References: <130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130347#issuecomment-991123919
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I meant that I don’t know if always building sqlite with the required option is acceptable, since it increases the closure size and could theoretically cause breakage in unrelated packages.
Adding the build flag to sqlite isn’t very complicated, I’ve already patched it locally in my nixpkgs clone. I’m just not sure if that is the preferred way of fixing this problem.

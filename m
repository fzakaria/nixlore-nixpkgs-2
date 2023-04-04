From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Tue, 04 Apr 2023 11:51:52 +0000
Message-ID: <224457.c1495840531@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1495840531
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**cuda**: it doesn't seem like we have any blockers. We have been experiencing certain issues with libstdc++ after the gcc11->gcc12 update, and they certainly must be solved before the release, but I think we're almost done with them. I'll edit the task list in this post when we have updates

- [x] https://github.com/NixOS/nixpkgs/issues/220341 (should be resolved by https://github.com/NixOS/nixpkgs/pull/223664)
- [x] https://github.com/NixOS/nixpkgs/issues/224646

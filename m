From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Sat, 25 Jul 2020 09:21:07 +0000
Message-ID: <93619.c663833306@nixpkgs.nixlore.dev>
In-Reply-To: <93619@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#issuecomment-663833306
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only have one small worry before merging this. The `go-task` binary is `task`, which is the same name as the binary for `taskwarrior`. This means that users would not be able to install both packages in their profile side by side. Is this a tool people would typically install in their profile or only in e.g. in the `nativeBuildInputs` of some other derivation? If the former, we may consider renaming the binary to e.g. `go-task`.

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm is writing config files to /
Date: Tue, 23 Aug 2022 09:10:00 +0000
Message-ID: <187963.c1223783408@nixpkgs.nixlore.dev>
In-Reply-To: <187963@nixpkgs.nixlore.dev>
References: <187963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187963#issuecomment-1223783408
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I can reproduce. For my case, in `/.cache` I saw one single file with `ksycoca5_` prefix, after some search it is likely cache for kbuildsycoca5 (`libsForQt5.kservice`). I have no idea what that package does so far though.

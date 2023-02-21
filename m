From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Tue, 21 Feb 2023 01:00:13 +0000
Message-ID: <215551.c1437718063@nixpkgs.nixlore.dev>
In-Reply-To: <215551@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#issuecomment-1437718063
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noisersup I found why unity is installed:
https://github.com/ThrowTheSwitch/Unity/issues/661

I posted a fix to unity:
https://github.com/ThrowTheSwitch/Unity/pull/662

Once this is fixed in unity, there will be no need to add --skip-subprojects.

Or, you can add this tiny patch to build with unity v2.5.2, which does not have
this issue:
https://gitlab.com/nirs/blkhash/-/merge_requests/89/diffs?commit_id=7687bbe227ea9dccd8d1fbd47d4f4477bd160c06

From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage cannot start Jupyter notebook
Date: Thu, 25 Jan 2024 10:35:52 +0000
Message-ID: <258458.c1909865227@nixpkgs.nixlore.dev>
In-Reply-To: <258458@nixpkgs.nixlore.dev>
References: <258458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258458#issuecomment-1909865227
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the Sage 10.3 patches weren't needed, and Sage 10.2 suffices. Since the 10.2 update is now on master (https://nixpk.gs/pr-tracker.html?pr=283322), this should be fixed. Please check once the channels update.

@zeuner A test would be good indeed, I will try to find a short way to do it (PRs welcome!). I added the `nbclassic` dependency in October, so it should be available even in NixOS 23.11. Maybe we could add a note about it to the 23.11 release notes, I'm not sure.

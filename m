From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libcxxabi on Darwin
Date: Thu, 24 Aug 2023 09:52:48 +0000
Message-ID: <251091.c1691372423@nixpkgs.nixlore.dev>
In-Reply-To: <251091@nixpkgs.nixlore.dev>
References: <251091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251091#issuecomment-1691372423
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, then it seems the logic is wrong. I'm going away imminently, any chance you could send a PR to change the logic so that those lines are not present if isDarwin, and ping @reckenrode on it (who helped with the darwin side for my PR). If this is still outstanding in September feel free to ping me here.

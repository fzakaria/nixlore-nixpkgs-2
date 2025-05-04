From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: init at 1.8.0
Date: Sun, 04 May 2025 02:03:13 +0000
Message-ID: <167076.c2848907678@nixpkgs.nixlore.dev>
In-Reply-To: <167076@nixpkgs.nixlore.dev>
References: <167076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167076#issuecomment-2848907678
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit I have rebased and updated to tusd `2.8.0`. I also fixed a race condition in the test (waiting for `tusd` to listen on its port after it has started). Please take another look.

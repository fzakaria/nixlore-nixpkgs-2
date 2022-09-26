From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22-05] octoprint: 1.8.1 -> 1.8.3
Date: Mon, 26 Sep 2022 04:15:41 +0000
Message-ID: <192858.c1257452507@nixpkgs.nixlore.dev>
In-Reply-To: <192858@nixpkgs.nixlore.dev>
References: <192858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192858#issuecomment-1257452507
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging in to the file mentioned in the error, I do see that there's a typo here.

![image](https://user-images.githubusercontent.com/7005773/192192407-94fb0a77-c4d4-45a4-aefa-cf466baea60a.png)

However, cloning the repository and checking out this commit has no such error.

![image](https://user-images.githubusercontent.com/7005773/192192582-f11f2dcd-1684-4552-be3a-1386b07400f2.png)

I've no idea how or why this has happened, though I really don't think it's this PR. Apologies for cluttering things up! I suppose I'm just plagued with my own random bugs for now :upside_down_face: 

---

Edit: It seems this may have just been an errant bit flip!

From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Sat, 25 Jun 2022 22:48:56 +0000
Message-ID: <165188.c1166373962@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1166373962
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moritzschaefer I'll test this again soon and see if the problems still exist. Maybe they have been fixed by now.

Last I worked with it, It was very unstable. Xorg crashes frequently causing the user to lose whatever they were working on in their session. I think this is mostly something NVIDIA needs to fix by implementing fixes into Xorg or their own drivers.

For me, this PR is serving mostly the purpose of:
- Having an implementation so the work isn't done a second time
- Testing on occasion to see if the problems still exist
- And something the curious and brave can use if they want

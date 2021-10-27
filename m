From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: make autostart entry start client from path
Date: Wed, 27 Oct 2021 21:53:03 +0000
Message-ID: <143215.c953338904@nixpkgs.nixlore.dev>
In-Reply-To: <143215@nixpkgs.nixlore.dev>
References: <143215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143215#issuecomment-953338904
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes (sorry for pinging you again)

I am thinking about creating/reviving an issue related to the segfaulting.

I currently do believe that it is a NixOs issue, though. 
I currently have a state where `.nextcloud-wrapped` does not crash, while `nextcloud` (where a bunch of variables are set) does crash:
![image](https://user-images.githubusercontent.com/29998721/139152899-476cdef6-0739-4b2c-87b0-2f71af1ce080.png)



To reproduce, install 21.05 nextcloud-client. Run it, quit it. Then install unstable nextcloud-client. When running it, **most** of the time it will be in a state where it will always segfault till the cache is cleared.

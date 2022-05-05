From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Some_applications_(blender,_zoom,_bespoke=E2=80=A6)_have_a_?= =?utf-8?q?part_of_the_screen_that_is_not_refreshing?=
Date: Thu, 05 May 2022 19:58:38 +0000
Message-ID: <171702.c1118992446@nixpkgs.nixlore.dev>
In-Reply-To: <171702@nixpkgs.nixlore.dev>
References: <171702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171702#issuecomment-1118992446
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it's really strange: I realized at some point that this time, the frozen part was not moving with blender (while it was moving with bespokesynth), and I reallized that it's position actually matches the position of the bespokesynth window:

![image](https://user-images.githubusercontent.com/2164118/167015285-eec455d8-9a7c-4da1-a54b-749343e3b4d7.png)

However, if I close bespokesynth, the frozen part of blender changes and becomes much bigger (here, the active part of the screen is the one in the middle):

![image](https://user-images.githubusercontent.com/2164118/167015678-726db048-c424-4126-b9c4-4eeb2926b151.png)

So I'm wondering if it's necessary that Bespokesynth is started in the background to observe this behavior. I'll try not to open bespokesynth in the coming days and see if I can observe it again.

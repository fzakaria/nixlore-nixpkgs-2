From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Mon, 23 Oct 2023 19:59:00 +0000
Message-ID: <256153.c1775927474@nixpkgs.nixlore.dev>
In-Reply-To: <256153@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#issuecomment-1775927474
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added another dockerTools function because in my experience that function is kind of broken for the usecase I was using it.

I wanted a behaviour kind of like happens with the official rclone container. After the image name you pass directly the arguments and by default you pass the command that would run inside that environment. That way the wrapper script would always run then use the rest of the arguments as the command itself to run.

Very simple to use and I don't need to break a function that is already being used somewhere.

![image](https://github.com/NixOS/nixpkgs/assets/15693688/6175fd5f-90e7-4fec-9b9f-503e68dd8150)

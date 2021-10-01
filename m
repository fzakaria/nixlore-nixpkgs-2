From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carla: do not double-wrap
Date: Fri, 01 Oct 2021 07:59:42 +0000
Message-ID: <140117.c932008133@nixpkgs.nixlore.dev>
In-Reply-To: <140117@nixpkgs.nixlore.dev>
References: <140117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140117#issuecomment-932008133
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just proposed here a proper fix for the bad `--app-name`, the compatibility with NSM has been tested: https://github.com/NixOS/nixpkgs/pull/140129 (I was not sure if I should use your method to patch as I'm not a patching expert. and as your method has the same number of wrappers (I think)... so I choose the existing solution to have minimal changes, let me know if you think your method provides a significant improvement)

From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: init at 1.111.0
Date: Sat, 05 Sep 2020 16:46:03 +0000
Message-ID: <97063.c687634378@nixpkgs.nixlore.dev>
In-Reply-To: <97063@nixpkgs.nixlore.dev>
References: <97063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97063#issuecomment-687634378
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, they had the wrong permission.

`rm: cannot remove '/home/davidak/.config/cudatext/py/cuda_tree_markdown/__init__.py': Permission denied`

Now it works.

![Screenshot from 2020-09-05 18-41-54](https://user-images.githubusercontent.com/91113/92309675-d6c47e80-efa7-11ea-8db7-513ac9872de5.png)

Also tested on different system.

From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow swap size and partition UUIDs to be specified in make-disk-image
Date: Mon, 03 May 2021 16:53:26 +0000
Message-ID: <121532.c831391470@nixpkgs.nixlore.dev>
In-Reply-To: <121532@nixpkgs.nixlore.dev>
References: <121532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121532#issuecomment-831391470
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code looks nice. I'm mostly with samueldr here and are more general image builder or something along those line would maybe be preferable. I have no idea how to continue from here, more options means more stuff we will have to support once we deprecate/rewrite this, but I also want progress. Would it be better to start from scratch and port stuff to the new image builders? it was quite hard to get any reviews for my changes for this file. I really dislike it being as old and weird as it is, but maybe changes should be made iterative (like in this PR).

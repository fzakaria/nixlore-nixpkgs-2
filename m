From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cage: 0.1.2.1 -> 0.1.3
Date: Fri, 30 Apr 2021 13:41:12 +0000
Message-ID: <119615.c830103462@nixpkgs.nixlore.dev>
In-Reply-To: <119615@nixpkgs.nixlore.dev>
References: <119615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119615#issuecomment-830103462
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test cage

The test should finally succeed now...  Seems like it's indeed related to the GPU driver. I guess switching to `virtio` should be fine (is faster anyway). Needed to rebase as I've fixed the existing test failure in #121190.

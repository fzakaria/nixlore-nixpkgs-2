From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: disable some potentially failing s3fs tests
Date: Sat, 06 Nov 2021 11:02:36 +0000
Message-ID: <144800.c962434678@nixpkgs.nixlore.dev>
In-Reply-To: <144800@nixpkgs.nixlore.dev>
References: <144800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144800#issuecomment-962434678
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Unfortunately we can't remove the `minio` dependency. Without it, `arrow-s3fs-test` will fail to start at all.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.google_resumable_media: fix tests
Date: Wed, 23 Sep 2020 06:09:51 +0000
Message-ID: <97768.r494210781@nixpkgs.nixlore.dev>
In-Reply-To: <97768@nixpkgs.nixlore.dev>
References: <97768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97768#pullrequestreview-494210781
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/97768
3 packages failed to build:
google-cloud-cpp python37Packages.google_cloud_bigquery python38Packages.google_cloud_bigquery

11 packages built:
crc32c dvc-with-remotes python27Packages.google_resumable_media python37Packages.google-crc32c python37Packages.google_cloud_automl python37Packages.google_cloud_storage python37Packages.google_resumable_media python38Packages.google-crc32c python38Packages.google_cloud_automl python38Packages.google_cloud_storage python38Packages.google_resumable_media
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

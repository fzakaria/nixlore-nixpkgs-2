From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse.plugins.matrix-synapse-s3-storage-provider: init at 1.2.1
Date: Sun, 30 Apr 2023 22:27:33 +0000
Message-ID: <229192.c1529153943@nixpkgs.nixlore.dev>
In-Reply-To: <229192@nixpkgs.nixlore.dev>
References: <229192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229192#issuecomment-1529153943
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plugin works fine but the script does not work yet
```
$ s3_media_upload
Traceback (most recent call last):
  File "/nix/store/2gf621526mk5dg8spk2zajww1qyyqw66-python3.10-matrix-synapse-s3-storage-provider-1.2.1/bin/.s3_media_upload-wrapped", line 11, in <module>
    import psycopg2
ModuleNotFoundError: No module named 'psycopg2'

From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: libva is Linux-only
Date: Wed, 18 Nov 2020 03:04:07 +0000
Message-ID: <104098.c729346288@nixpkgs.nixlore.dev>
In-Reply-To: <104098@nixpkgs.nixlore.dev>
References: <104098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104098#issuecomment-729346288
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding

```
    "-Dv4l2codecs=disabled"
```

to the pile-o-switches made it compile for me.

From: "takov751" <takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.waveform: init at 1.6.1
Date: Thu, 27 Apr 2023 17:30:42 +0000
Message-ID: <228442.c1526074191@nixpkgs.nixlore.dev>
In-Reply-To: <228442@nixpkgs.nixlore.dev>
References: <228442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228442#issuecomment-1526074191
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realized that the structure was not what it was suppose to be. 
nixpkgs-review

1 package built:
obs-studio-plugins.waveform

```
result
├── lib
│   └── obs-plugins
│       └── waveform.so
└── share
    └── obs
        └── obs-plugins
            └── waveform
                ├── gradient.effect
                └── locale
                    ├── en-US.ini
                    └── zh-CN.ini

```

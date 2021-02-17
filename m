From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Wed, 17 Feb 2021 19:20:56 +0000
Message-ID: <93401.c780791509@nixpkgs.nixlore.dev>
In-Reply-To: <93401@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#issuecomment-780791509
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and tested again.

@SuperSandro2000 can you merge quickly before it diverges again?

To test:

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f /home/davidak/code/nixpkgs/ espeak

[davidak@gaming:~/code/nixpkgs]$ for i in {1..8}; do echo "mb/mb-de$i"; espeak -v mb/mb-de$i "Er hat übermächtige Käsefüße!"; done
mb/mb-de1
mb/mb-de2
mb/mb-de3
mb/mb-de4
mb/mb-de5
mb/mb-de6
mb/mb-de7
mb/mb-de8
```

You should hear different voices.

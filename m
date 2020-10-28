From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: place alsaLib in lib search patch
Date: Wed, 28 Oct 2020 12:38:48 +0000
Message-ID: <101314.c717905303@nixpkgs.nixlore.dev>
In-Reply-To: <101314@nixpkgs.nixlore.dev>
References: <101314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101314#issuecomment-717905303
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be doable: I could create an audio loopback and record that to a WAV file.
Checking if audio is working should be simple as checking if the file is nonempty.

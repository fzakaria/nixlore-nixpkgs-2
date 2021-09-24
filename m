From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roc Toolkit
Date: Fri, 24 Sep 2021 17:33:09 +0000
Message-ID: <129567.c926804187@nixpkgs.nixlore.dev>
In-Reply-To: <129567@nixpkgs.nixlore.dev>
References: <129567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129567#issuecomment-926804187
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the modules are constantly using network bandwidth even when I’m not sending any sound

That might be because Roc is meant to match things like AES67 and S/PDIF and as such has to carry a clock sync signal at all times

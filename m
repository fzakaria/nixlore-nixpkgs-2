From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 06 Oct 2022 00:49:05 +0000
Message-ID: <191922.r1132185363@nixpkgs.nixlore.dev>
In-Reply-To: <191922@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#pullrequestreview-1132185363
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I took a look at your module and have a few comments. I think you should take a look at [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) which explains how many of these options can be converted into `freeform` module options.

Please don't hesitate to ping me if you have any questions.

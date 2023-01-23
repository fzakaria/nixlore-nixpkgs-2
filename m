From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: depend on libiconv unconditionally
Date: Mon, 23 Jan 2023 00:04:36 +0000
Message-ID: <212180.c1399648193@nixpkgs.nixlore.dev>
In-Reply-To: <212180@nixpkgs.nixlore.dev>
References: <212180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212180#issuecomment-1399648193
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and for some packages it would be unnecessary churn, e.g. if they only support Darwin, or only Darwin and Linux

I don't get this part. If they only support Darwin, then `optional isDarwin` seems to make even less sense?

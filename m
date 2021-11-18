From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: init at 5.20.4
Date: Thu, 18 Nov 2021 07:38:28 +0000
Message-ID: <145322.c972610794@nixpkgs.nixlore.dev>
In-Reply-To: <145322@nixpkgs.nixlore.dev>
References: <145322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145322#issuecomment-972610794
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @bjornfor, thanks for your input. I'm planning on incorporating both changes, with minor adjustments:

- I plan to prepend the path instead of patching the script
- I'd like to get the udev rules in, but making the behaviour more predictable for the user: installing REW globally shouldn't change the behaviour of the system. I'm wondering if a separate package / output would be a more sensible choice.

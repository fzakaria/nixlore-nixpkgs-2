From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 26 Aug 2021 20:20:24 +0000
Message-ID: <130380.c906716083@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-906716083
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bootet into the system and can reproduce the issue.

The greeter is messed up. The background is black (instead of grey), the wingpanel is on the second screen and the cursor is not visible first, after a minute or so the cursor is an **x**.

![signal-2021-08-26-220350](https://user-images.githubusercontent.com/91113/131029849-cb284f5f-cdda-49c4-8dcf-8e019260a880.jpeg)

I can log in, but get this "something has gone wrong". I can start programs, but the window decoration is broken. The round corners are missing.

![signal-2021-08-26-220445](https://user-images.githubusercontent.com/91113/131029962-ac6dafea-93be-4410-8ee2-23412df8e7ac.jpeg)

Here is the full syslog since boot: https://gist.github.com/davidak/ba153009458f1598dfae328d0de9423f

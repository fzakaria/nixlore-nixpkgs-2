From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 8.0.5 -> 8.0.6
Date: Thu, 15 Jul 2021 22:24:01 +0000
Message-ID: <130201.c881049505@nixpkgs.nixlore.dev>
In-Reply-To: <130201@nixpkgs.nixlore.dev>
References: <130201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130201#issuecomment-881049505
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum there is something strange happening here.
The SHA-256 sets for `srcStatic` is the same that the one currently displayed on the Grafana download page `252a4d022f4dbd9a68d07cdd0e6762d62fa53462f294781cb53e8f3d61cd8649`

![Screenshot Grafana download page](https://user-images.githubusercontent.com/737767/125860116-a6f9aa38-b44a-4924-a584-78e7fa1af864.png)

If I attempt to get the archive from another endpoint I get another archive with the SHA-256 `827656b523e9eed3e51cba2b8e547eaa79f7656ca8a8bf735591d1210b35627a`. And that does not match what's retrieved by OfBorg (`04b70a13d8e4f608bac5d59f8596646f2c764abb75b8b857914db81f67cd9cb2`).

I suspect something wrong happened with the release and there are some caches at play. I will try again in a few hours.

For reference I have a diffoscope HTML report of the two archives I have retrieved can be found here: https://gist.github.com/LeSuisse/4d0f7e4a0866b42499276ed1ae2f5c20

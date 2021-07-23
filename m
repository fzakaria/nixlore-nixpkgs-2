From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Fix the text rendering (some text was invisible)
Date: Fri, 23 Jul 2021 07:58:37 +0000
Message-ID: <131100.c885467579@nixpkgs.nixlore.dev>
In-Reply-To: <131100@nixpkgs.nixlore.dev>
References: <131100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131100#issuecomment-885467579
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm now that the fix works as expected.

Without this PR:
![sandbox_info](https://user-images.githubusercontent.com/7537109/126753177-9c76b6a3-5be4-44d4-9384-f9d7c2cdba3b.png)

With this PR:
![sandbox_info](https://user-images.githubusercontent.com/7537109/126753208-0eb0465e-02ab-4769-9072-f5f305baa439.png)

From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: 1.3.6.3 -> 1.3.7.0
Date: Sat, 07 Oct 2023 21:30:18 +0000
Message-ID: <259149.c1751822192@nixpkgs.nixlore.dev>
In-Reply-To: <259149@nixpkgs.nixlore.dev>
References: <259149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259149#issuecomment-1751822192
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 259149` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vulkan-cts

---

I also ran `dEQP-VK.api.smoke.*`, which all passed. Unfortunately I don't have any hardware/driver to test on that supports `VK_KHR_video_queue`, but I confirmed that it didn't crash with `dEQP-VK.video.*`.

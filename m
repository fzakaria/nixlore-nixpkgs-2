From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] tensile: 5.4.2 -> 5.4.3
Date: Sun, 07 May 2023 14:51:09 +0000
Message-ID: <218901.c1537459923@nixpkgs.nixlore.dev>
In-Reply-To: <218901@nixpkgs.nixlore.dev>
References: <218901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218901#issuecomment-1537459923
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also seeing the issue on master @superherointj were you trying with `--rebuild`?

I was able to replicate problem in master after adding `--rebuild`.
![image](https://user-images.githubusercontent.com/5861043/236684837-b064d4e5-167f-49fc-ae8c-61c082246f39.png)

Logs: https://termbin.com/plfn3

At commit:
![image](https://user-images.githubusercontent.com/5861043/236684942-74322a50-c776-401f-9d40-3a7d47a24846.png)

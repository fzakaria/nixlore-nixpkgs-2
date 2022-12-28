From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 11:26:55 +0000
Message-ID: <207109.c1366581498@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366581498
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>BTW, that ``torch.tensor([[1,2],[3,4]]).to(torch.device('cuda'))`` is still failing.

With ``torchWithRocm``, right? Works for me?
![Screenshot from 2022-12-28 05-26-01](https://user-images.githubusercontent.com/93990818/209805192-0105a9a5-0174-4d21-b6af-7c5948028173.png)

From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heketi: init at 10.4.1
Date: Tue, 20 Sep 2022 10:03:14 +0000
Message-ID: <191188.c1252125891@nixpkgs.nixlore.dev>
In-Reply-To: <191188@nixpkgs.nixlore.dev>
References: <191188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191188#issuecomment-1252125891
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the clarification!
I appreciate your efforts of keeping the UX of nixpkgs high by sharing your concerns.

After reading the [linked comment in the PR](https://github.com/heketi/heketi/pull/1904#issuecomment-1197100513) and the [corresponding issue on the k8s/CSI side](https://github.com/kubernetes/kubernetes/issues/100897) I would agree, that the project is deprecated.
In this light, I think the overhead from upcoming issues with an archived project outweighs the benefits of integrating it in nixpkgs.

I was not aware of the existence of NUR and think this might be a good place of holding such a legacy package, without affecting nixpkgs.

Anyways, thank you very much!

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.torchmetrics: 0.8.2 -> 0.9.0
Date: Thu, 02 Jun 2022 02:58:20 +0000
Message-ID: <175863.c1144368854@nixpkgs.nixlore.dev>
In-Reply-To: <175863@nixpkgs.nixlore.dev>
References: <175863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175863#issuecomment-1144368854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> torchmetrics

I tried adding `pycocotools` to `checkInputs` but there are more errors:
```
_________________ ERROR collecting tests/detection/test_map.py _________________
tests/detection/test_map.py:31: in <module>
    with open(_SAMPLE_DETECTION_SEGMENTATION) as fp:
E   FileNotFoundError: [Errno 2] No such file or directory: '/build/source/_data/detection/instance_segmentation_inputs.json'
```
@SomeoneSerge Can you open your own PR for the update?

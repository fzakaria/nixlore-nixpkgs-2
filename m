From: "neurolabusc" <neurolabusc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Tue, 12 Apr 2022 20:35:30 +0000
Message-ID: <165477.c1097191300@nixpkgs.nixlore.dev>
In-Reply-To: <165477@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#issuecomment-1097191300
X-GitHub-Login: neurolabusc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rbreslow the basic [dcm_qa includes a JPEG2000 test](https://github.com/neurolabusc/dcm_qa/tree/master/In/Orientation/axmb/AxInt36mb). Each commit of dcm2niix is tested against dcm_qa (Siemens), dcm_qa_nih (Siemens, GE) and dcm_qa_uih (UIH). 

You can use Github's search for a full list of [dcm_qa_*](https://github.com/neurolabusc?tab=repositories&q=dcm_qa&type=&language=&sort=). Most of these were to demonstrate edge cases and I only test these on a very irregular basis.

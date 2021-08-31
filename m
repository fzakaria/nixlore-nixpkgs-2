From: "wnklmnn" <wnklmnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ausweisapp2 does not see smartphone as network-device
Date: Tue, 31 Aug 2021 12:28:26 +0000
Message-ID: <136269.c909191258@nixpkgs.nixlore.dev>
In-Reply-To: <136269@nixpkgs.nixlore.dev>
References: <136269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136269#issuecomment-909191258
X-GitHub-Login: wnklmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,  it seems to be necessary to open port 24727 to be able to use a smartphone as a reader.
https://github.com/Governikus/AusweisApp2/blob/08d15199489e13b084fa515a6490787bcf3414fb/docs/installation/README.en.rst#used-network-ports 

`networking.firewall.allowedUDPPorts = [ 24727 ];` allowed me to connect my smartphone as a reader.

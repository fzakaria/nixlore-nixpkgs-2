From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pluto: 5.6.0 -> 5.7.0
Date: Thu, 31 Mar 2022 06:42:03 +0000
Message-ID: <166466.c1084157838@nixpkgs.nixlore.dev>
In-Reply-To: <166466@nixpkgs.nixlore.dev>
References: <166466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166466#issuecomment-1084157838
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks ok:
```
/nix/store/lm4s5yqxpbq02ryldfhgalp9q8g8amf8-pluto-5.7.0/bin/pluto detect-helm                                                                                                                                                                                                   09:40:36
NAME                                                               KIND                VERSION          REPLACEMENT   REMOVED   DEPRECATED  
prometheus-operator/prometheus-operator-kube-state-metrics         PodSecurityPolicy   policy/v1beta1                 false     true        
prometheus-operator/prometheus-operator-prometheus-node-exporter   PodSecurityPolicy   policy/v1beta1                 false     true        
prometheus-operator/prometheus-operator-alertmanager               PodSecurityPolicy   policy/v1beta1                 false     true        
prometheus-operator/prometheus-operator-operator                   PodSecurityPolicy   policy/v1beta1                 false     true        
prometheus-operator/prometheus-operator-prometheus                 PodSecurityPolicy   policy/v1beta1                 false     true
```

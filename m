From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.34 -> 1.19.39
Date: Mon, 29 Mar 2021 15:44:26 +0000
Message-ID: <117937.r623379229@nixpkgs.nixlore.dev>
In-Reply-To: <117937@nixpkgs.nixlore.dev>
References: <117937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117937#pullrequestreview-623379229
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/117937

10 packages marked as broken and skipped:
awsebcli mlflow-server python38Packages.cartopy python38Packages.flower python38Packages.geopandas python38Packages.osmnx python39Packages.cartopy python39Packages.flower python39Packages.geopandas python39Packages.osmnx

3 packages failed to build:
certbot-full python38Packages.certbot-dns-route53 python39Packages.certbot-dns-route53

127 packages built:
aws-adfs aws-google-auth aws-mfa aws-sam-cli awscli awslogs barman bash-my-aws buildbot buildbot-full buildbot-ui checkov cloud-custodian credstash deja-dup duplicity duply dvc-with-remotes elasticsearch-curator git-remote-codecommit home-assistant iceshelf lexicon luigi mapproxy nixops python38Packages.aiobotocore python38Packages.aws-sam-translator python38Packages.aws-xray-sdk python38Packages.boto3 python38Packages.botocore python38Packages.celery python38Packages.cfn-lint python38Packages.chalice python38Packages.django-anymail python38Packages.django-raster python38Packages.djmail python38Packages.ec2instanceconnectcli python38Packages.fiona python38Packages.flowlogs_reader python38Packages.fs-s3fs python38Packages.gensim python38Packages.gradient python38Packages.hass-nabucasa python38Packages.kombu python38Packages.labelbox python38Packages.mapbox python38Packages.moto python38Packages.pycognito python38Packages.pynamodb python38Packages.rasterio python38Packages.s3fs python38Packages.s3transfer python38Packages.sagemaker python38Packages.sapi-python-client python38Packages.scrapy python38Packages.scrapy-deltafetch python38Packages.scrapy-fake-useragent python38Packages.scrapy-splash python38Packages.serverlessrepo python38Packages.slack-sdk python38Packages.slicedimage python38Packages.smart_open python38Packages.snowflake-connector-python python38Packages.snowflake-sqlalchemy python38Packages.tensorboardx python38Packages.warrant python39Packages.aiobotocore python39Packages.aws-adfs python39Packages.aws-sam-translator python39Packages.aws-xray-sdk python39Packages.boto3 python39Packages.botocore python39Packages.buildbot python39Packages.buildbot-full python39Packages.buildbot-ui python39Packages.celery python39Packages.cfn-lint python39Packages.chalice python39Packages.credstash python39Packages.django-anymail python39Packages.django-raster python39Packages.djmail python39Packages.ec2instanceconnectcli python39Packages.fiona python39Packages.flowlogs_reader python39Packages.fs-s3fs python39Packages.gradient python39Packages.hass-nabucasa python39Packages.kombu python39Packages.labelbox python39Packages.mapbox python39Packages.moto python39Packages.pycognito python39Packages.pynamodb python39Packages.rasterio python39Packages.s3fs python39Packages.s3transfer python39Packages.sagemaker python39Packages.sapi-python-client python39Packages.scrapy python39Packages.scrapy-deltafetch python39Packages.scrapy-fake-useragent python39Packages.scrapy-splash python39Packages.serverlessrepo python39Packages.slack-sdk python39Packages.slicedimage python39Packages.snowflake-connector-python python39Packages.snowflake-sqlalchemy python39Packages.tensorboardx python39Packages.warrant s3bro s4cmd snakemake sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.hubsrht sourcehut.listssrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.todosrht ssm-session-manager-plugin streamlit tts
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
